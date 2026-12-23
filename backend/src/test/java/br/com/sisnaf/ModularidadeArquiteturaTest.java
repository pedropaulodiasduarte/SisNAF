package br.com.sisnaf;

import com.tngtech.archunit.core.domain.JavaClasses;
import com.tngtech.archunit.core.importer.ClassFileImporter;
import com.tngtech.archunit.core.importer.ImportOption;
import org.junit.jupiter.api.Test;
import org.springframework.modulith.core.ApplicationModules;

import static com.tngtech.archunit.lang.syntax.ArchRuleDefinition.classes;
import static com.tngtech.archunit.lang.syntax.ArchRuleDefinition.noClasses;

class ModularidadeArquiteturaTest {

    private static final JavaClasses CLASSES_DE_PRODUCAO = new ClassFileImporter()
            .withImportOption(ImportOption.Predefined.DO_NOT_INCLUDE_TESTS)
            .importPackages("br.com.sisnaf");

    @Test
    void deveRespeitarFronteirasDosModulosSpringModulith() {
        ApplicationModules.of(SisnafApplication.class).verify();
    }

    @Test
    void sharedNaoDeveDependerDeModulosDeNegocio() {
        noClasses()
                .that().resideInAPackage("br.com.sisnaf.shared..")
                .should().dependOnClassesThat().resideInAnyPackage(
                        "br.com.sisnaf.naf..",
                        "br.com.sisnaf.licitacao..",
                        "br.com.sisnaf.catalogo..",
                        "br.com.sisnaf.identidade.."
                )
                .allowEmptyShould(true)
                .check(CLASSES_DE_PRODUCAO);
    }

    @Test
    void controllersDeModulosDevemSerPackagePrivate() {
        classes()
                .that().resideInAnyPackage(
                        "br.com.sisnaf.naf.api..",
                        "br.com.sisnaf.licitacao.api..",
                        "br.com.sisnaf.catalogo.api..",
                        "br.com.sisnaf.identidade.api.."
                )
                .and().haveSimpleNameEndingWith("Controller")
                .should().bePackagePrivate()
                .allowEmptyShould(true)
                .check(CLASSES_DE_PRODUCAO);
    }

    @Test
    void repositoriosJpaDeModulosDevemSerPackagePrivate() {
        classes()
                .that().resideInAnyPackage(
                        "br.com.sisnaf.naf.infrastructure..",
                        "br.com.sisnaf.licitacao.infrastructure..",
                        "br.com.sisnaf.catalogo.infrastructure..",
                        "br.com.sisnaf.identidade.infrastructure.."
                )
                .and().haveSimpleNameStartingWith("Jpa")
                .and().haveSimpleNameEndingWith("Repository")
                .should().bePackagePrivate()
                .allowEmptyShould(true)
                .check(CLASSES_DE_PRODUCAO);
    }
}
