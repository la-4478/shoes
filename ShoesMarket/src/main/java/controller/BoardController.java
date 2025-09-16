package controller;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.BoardDAO;
import model.BoardDTO;

public class BoardController extends HttpServlet {
	public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException{
		doPost(req, res);
	}
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException{
		String ReuqstURI = req.getRequestURI();
		String contextPath = req.getContextPath();
		String command = ReuqstURI.substring(contextPath.length());
		
		res.setContentType("text/html; charset=utf-8");
		req.setCharacterEncoding("utf-8");
		
		if(command.equals("/BoardListAction.do")){// 등록된 글 목록 페이지 출력하기
			requestBoardList(req);
			RequestDispatcher rd = req.getRequestDispatcher("/board/list.jsp");
			rd.forward(req, res);
		}else if(command.equals("/BoardWriterForm.do")) { // 글 등록 페이지 출력
			if(!requestLoginName(req,res)) {
				return;
			}
			RequestDispatcher rd = req.getRequestDispatcher("/board/writeform.jsp");
			rd.forward(req, res);
		}else if(command.equals("/BoardWriterAction.do")) { // 새로운 글 등록 
			requestBoardWrite(req);
			RequestDispatcher rd = req.getRequestDispatcher("/BoardListAction.do");
			rd.forward(req, res);
		}else if(command.equals("/BoardViewAction.do")) { // 선택된 글 상자 페이지 가져오기
			requestBoardView(req);
			RequestDispatcher rd = req.getRequestDispatcher("/board/view.jsp");
			rd.forward(req, res);
		}else if(command.equals("/BoardView.do")) { // 글 상세 페이지 출력하기
			RequestDispatcher rd = req.getRequestDispatcher("/board/view.jsp");
			rd.forward(req, res);
		}else if(command.equals("/BoardUpdateForm.do")) {
		    int num = Integer.parseInt(req.getParameter("num"));
		    BoardDAO dao = BoardDAO.getInstance();
		    BoardDTO dto = dao.getBoardByNum(num);
		    req.setAttribute("dto", dto);
		    RequestDispatcher rd = req.getRequestDispatcher("/board/writeupdate.jsp");
		    rd.forward(req, res);
		}else if(command.equals("/BoardUpdateAction.do")) {
			requestBoardUpdate(req, res);
	        res.sendRedirect(contextPath + "/BoardListAction.do");
		}else if(command.equals("/BoardDeleteAction.do")) {// 선택된 글 삭제하기
			requestBoardDelete(req);
			RequestDispatcher rd = req.getRequestDispatcher("/BoardListAction.do");
			rd.forward(req, res);
		}
	}
	private void requestBoardList(HttpServletRequest req) { // 등록된 글 목록 가져오기
		int page = 1;
		int limit = 10;
		
	    if (req.getParameter("page") != null) {
	        page = Integer.parseInt(req.getParameter("page"));
	    }
	    String item = req.getParameter("item");
	    String text = req.getParameter("text");
	    
	    BoardDAO dao = BoardDAO.getInstance();
	    int listcount = dao.getListCount(item, text);
	    ArrayList<BoardDTO> list = dao.getBoardList(page, limit, item, text);
	    int maxPage = (listcount + limit - 1) / limit;
	    req.setAttribute("page", page);
	    req.setAttribute("maxPage", maxPage);
	    req.setAttribute("listcount", listcount);
	    req.setAttribute("list", list);
	}
	// 인증된 사용자명 가져오기
	private boolean requestLoginName(HttpServletRequest req, HttpServletResponse res) throws IOException {
	    String id = (String)req.getSession().getAttribute("userId");
	    
	    if(id == null) {
	    	res.sendRedirect("login.jsp");
	    	return false;
	    }

	    BoardDAO dao = BoardDAO.getInstance();
	    String name = dao.getLoginNameById(id);

	    req.setAttribute("name", name);
	    req.setAttribute("id", id);
	    return true;
	}

	// 새로운 글 등록
	private void requestBoardWrite(HttpServletRequest req) {
		BoardDAO dao = BoardDAO.getInstance();
		BoardDTO dto = new BoardDTO();
		
		dto.setId(req.getParameter("id"));
		dto.setName(req.getParameter("name"));
		dto.setSubject(req.getParameter("subject"));
		dto.setContent(req.getParameter("content"));
		dto.setRegist_day(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date()));
		dto.setHit(0);
		dto.setIp(req.getRemoteAddr());
		dao.insertBoard(dto);
	}
	// 선택된 글 상세 페이지 가져오기
	private void requestBoardView(HttpServletRequest req) { 
		int num = Integer.parseInt(req.getParameter("num"));
		BoardDAO dao = BoardDAO.getInstance();
		
		dao.updateHit(num);
		BoardDTO dto = dao.getBoardByNum(num);
		
		req.setAttribute("dto", dto);
	}
	// 선택된 글 내용 수정하기
	private void requestBoardUpdate(HttpServletRequest req, HttpServletResponse res) {
	    BoardDAO dao = BoardDAO.getInstance();
	    BoardDTO dto = new BoardDTO();
	    
	    dto.setNum(Integer.parseInt(req.getParameter("num")));
	    dto.setSubject(req.getParameter("subject"));
	    dto.setContent(req.getParameter("content"));
	    
	    dao.updateBoard(dto);
	}
	// 선택된 글 내용 삭제하기
	private void requestBoardDelete(HttpServletRequest req) {
		int num = Integer.parseInt(req.getParameter("num"));
		BoardDAO dao = BoardDAO.getInstance();
		
		dao.deleteBoard(num);
	}
}
