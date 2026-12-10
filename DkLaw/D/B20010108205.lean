import DkLaw.Basic

namespace DkLaw.D.B20010108205
open DkLaw

def law : Law :=
  ⟨"B20010108205", "/eli/lta/2001/1082", "BEKH",
   "Bekendtgørelse om fastsættelse af bidrag for 2002 fra private arbejdsgivere til dækning af administrationsudgifter i forbindelse med udbetaling af og modregning i kompensationsbeløbet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010108205
