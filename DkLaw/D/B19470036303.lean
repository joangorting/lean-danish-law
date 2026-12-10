import DkLaw.Basic

namespace DkLaw.D.B19470036303
open DkLaw

def law : Law :=
  ⟨"B19470036303", "/eli/lta/1947/363", "ANDH",
   "Anordning angaaende Fuldbyrdelse af Fængselsstraf for Personer, dømt efter Lov Nr. 259 af 1. Juli 1945 om Tillæg til Borgerlig Straffelov angaaende Forræderi og anden landsskadelig Virksomhed.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19470036303
