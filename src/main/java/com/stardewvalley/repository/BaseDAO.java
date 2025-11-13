package com.stardewvalley.repository;

import java.util.List;

/**
 * 基础DAO接口
 * 定义通用的CRUD操作
 * @param <T> 实体类型
 * @param <K> 主键类型
 */
public interface BaseDAO<T, K> {
    
    /**
     * 插入实体
     * @param entity 要插入的实体
     * @return 插入成功返回生成的ID，失败返回null
     */
    K insert(T entity);
    
    /**
     * 根据ID查询实体
     * @param id 主键ID
     * @return 查询到的实体，不存在返回null
     */
    T findById(K id);
    
    /**
     * 查询所有实体
     * @return 实体列表
     */
    List<T> findAll();
    
    /**
     * 更新实体
     * @param entity 要更新的实体
     * @return 更新成功返回true，失败返回false
     */
    boolean update(T entity);
    
    /**
     * 根据ID删除实体
     * @param id 主键ID
     * @return 删除成功返回true，失败返回false
     */
    boolean deleteById(K id);
    
    /**
     * 统计总数
     * @return 实体总数
     */
    long count();
    
    /**
     * 检查实体是否存在
     * @param id 主键ID
     * @return 存在返回true，不存在返回false
     */
    boolean exists(K id);
}