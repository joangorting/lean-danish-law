import DkLaw.Basic

namespace DkLaw.D.B19450049703
open DkLaw

def law : Law :=
  ⟨"B19450049703", "/eli/lta/1945/497", "ANDH",
   "Kongelig Anordning om Fuldbyrdelse af Livsstraf idømt i Medfør af Lov Nr. 259 af 1. Juni 1945 om Tillæg til Borgerlig Straffelov angaaende Forræderi og anden landsskadelig Virksomhed.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19450049703
