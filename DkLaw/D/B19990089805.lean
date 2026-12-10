import DkLaw.Basic

namespace DkLaw.D.B19990089805
open DkLaw

def law : Law :=
  ⟨"B19990089805", "/eli/lta/1999/898", "BEKH",
   "Bekendtgørelse om fastsættelse af bidrag for 2000 fra private arbejdsgivere til finansiering af ATP-bidraget for medlemmer af arbejdsløshedskasser, der modtager arbejdsløshedsdagpenge eller kursusgodt", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990089805
