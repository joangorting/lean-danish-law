import DkLaw.Basic

namespace DkLaw.D.B19330025305
open DkLaw

def law : Law :=
  ⟨"B19330025305", "/eli/lta/1933/253", "BEKH",
   "Bekendtgørelse om Trykfejl i Anordning af 29.juni 1933 om Frednings- og Ordensbestemmelser for Fiskeriet i de til Kongerigerne Danmark og Sverige grænsende Farvande.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19330025305
