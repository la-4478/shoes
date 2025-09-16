package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import database.DBconn;

public class BoardDAO {
	private static BoardDAO instance;
	
	public static BoardDAO getInstance() {
		if(instance == null)
			instance = new BoardDAO();
		return instance;
	}
	//board 테이블의 레코드 개수
	public int getListCount(String item, String text) {
	    int count = 0;
	    boolean isSearch = item != null && !item.isEmpty() && text != null && !text.isEmpty();

	    String sql;
	    if (isSearch) {
	        sql = "SELECT COUNT(*) FROM board WHERE " + item + " LIKE ?";
	    } else {
	        sql = "SELECT COUNT(*) FROM board";
	    }

	    try (Connection conn = DBconn.getConnection();
	         PreparedStatement pstmt = conn.prepareStatement(sql)) {

	        if (isSearch) {
	            pstmt.setString(1, "%" + text + "%");
	        }

	        try (ResultSet rs = pstmt.executeQuery()) {
	            if (rs.next()) {
	                count = rs.getInt(1);
	            }
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return count;
	}

	//board 테이블의 레코드 가져오기	
	public ArrayList<BoardDTO> getBoardList(int page, int limit, String item, String text) {
	    ArrayList<BoardDTO> list = new ArrayList<>();
	    int start = (page - 1) * limit;
	    
	    String sql;
	    boolean isSearch = (item != null && !item.isEmpty() && text != null && !text.isEmpty());

	    if (isSearch) {
	        sql = "SELECT * FROM board WHERE " + item + " LIKE ? ORDER BY num DESC LIMIT ?, ?";
	    } else {
	        sql = "SELECT * FROM board ORDER BY num DESC LIMIT ?, ?";
	    }
	    
	    try (Connection conn = DBconn.getConnection();
	         PreparedStatement pstmt = conn.prepareStatement(sql)) {
	        
	    	if (isSearch) {
	            pstmt.setString(1, "%" + text + "%");
	            pstmt.setInt(2, start);
	            pstmt.setInt(3, limit);
	        } else {
	            pstmt.setInt(1, start);
	            pstmt.setInt(2, limit);
	        }

	        ResultSet rs = pstmt.executeQuery();
	        
	        while (rs.next()) {
	            BoardDTO board = new BoardDTO();
	            board.setNum(rs.getInt("num"));
	            board.setId(rs.getString("id"));
	            board.setName(rs.getString("name"));
	            board.setSubject(rs.getString("subject"));
	            board.setContent(rs.getString("content"));
	            board.setRegist_day(rs.getString("regist_day"));
	            board.setHit(rs.getInt("hit"));
	            board.setIp(rs.getString("ip"));
	            list.add(board);
	        }
	        rs.close();
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}


	public String getLoginNameById(String id){ //usersign 테이블에서  인증된 id의 사용자명 가져오기
		String name=null;
		String sql = "select name_id from usersign where id=?";
		try(Connection conn = DBconn.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(sql)){
			pstmt.setString(1, id);
			ResultSet rs = pstmt.executeQuery();
			
			if(rs.next()) {
				name = rs.getString("name_id");
			}
			rs.close();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return name;
		
	}
	public void insertBoard(BoardDTO board) { //board 테이블에 새로운 글 삽입하기
		String sql = "insert into board(id, name, subject, content, regist_day, hit, ip) values(?,?,?,?,?,?,?)";
		try(Connection conn = DBconn.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(sql)){
			pstmt.setString(1, board.getId());
			pstmt.setString(2, board.getName());
			pstmt.setString(3, board.getSubject());
			pstmt.setString(4, board.getContent());
			pstmt.setString(5, board.getRegist_day());
			pstmt.setInt(6, board.getHit());
			pstmt.setString(7, board.getIp());
			pstmt.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
		
	}
	
	public void updateHit(int num) {//선택된 글의 조회 수 증가 시키기
		String sql = "update board set hit = hit + 1 where num=? ";
		try(Connection conn = DBconn.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(sql)){
			pstmt.setInt(1, num);
			pstmt.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	public BoardDTO getBoardByNum(int num) {//선택된 글 상세 내용 가져오기
		BoardDTO board = null;
		String sql = "select * from board where num=?";
		try(Connection conn = DBconn.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(sql)){
			pstmt.setInt(1, num);
			ResultSet rs = pstmt.executeQuery();
			if(rs.next()) {
				board = new BoardDTO();
				board.setNum(rs.getInt("num"));
				board.setId(rs.getString("id"));
				board.setName(rs.getString("name"));
				board.setSubject(rs.getString("subject"));
				board.setContent(rs.getString("content"));
				board.setRegist_day(rs.getString("regist_day"));
				board.setHit(rs.getInt("hit"));
				board.setIp(rs.getString("ip"));
			}
			rs.close();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return board;
	}
	
	public void updateBoard(BoardDTO board) { //선택된 글 수정하기
		String sql ="update board set subject=?, content=? where num=?";
		
		try(Connection conn = DBconn.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(sql)){
			pstmt.setString(1, board.getSubject());
			pstmt.setString(2, board.getContent());
			pstmt.setInt(3, board.getNum());
			pstmt.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	public void deleteBoard(int num) { // 선택된 글 삭제하기
		String sql = "delete from board where num=?";
		try(Connection conn = DBconn.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(sql)){
			pstmt.setInt(1, num);
			pstmt.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
}
