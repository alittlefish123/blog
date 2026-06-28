package com.example.blog2.service;

import com.example.blog2.dao.ProjectRepository;
import com.example.blog2.po.Project;
import com.example.blog2.util.MyBeanUtils;
import com.example.blog2.util.MyOSSUtil;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * @author hikari
 * @version 1.0
 * @date 2021/7/12 21:08
 */
@Service
public class ProjectServiceImpl implements ProjectService {

    @Autowired
    private ProjectRepository projectRepository;

    @Override
    public List<Project> listProject() {
//        return projectRepository.findAll();
        List<Project> projects= projectRepository.findAll();
        System.out.println(projects);
        projects.stream().forEach(project -> {
            project.setPic_name(project.getPic_url());
            project.setPic_url(MyOSSUtil.getUrl(project.getTitle()+"/"+project.getPic_url(),"zhq-projects"));
        });
        return projects;
    }

    @Override
    public void deleteProject(Long id) {
        projectRepository.deleteById(id);
    }

    @Override
    public Project saveProject(Project project) {
        return projectRepository.save(project);
    }

    @Override
    public Project updateProject(Long id, Project project) {
        Project p = projectRepository.getOne(id);
        BeanUtils.copyProperties(project,p, MyBeanUtils.getNullPropertyNames(project));
        return projectRepository.save(p);
    }
}
