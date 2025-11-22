package com.sistema.proveedores.repository;

import com.sistema.proveedores.model.Proveedor;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProveedorRepository extends JpaRepository<Proveedor, Long> {
    
    List<Proveedor> findByEmpresaContainingIgnoreCase(String empresa);
    
    List<Proveedor> findByContactoContainingIgnoreCase(String contacto);
    
    List<Proveedor> findByEmailContainingIgnoreCase(String email);
}