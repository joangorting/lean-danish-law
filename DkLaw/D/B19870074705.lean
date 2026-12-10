import DkLaw.Basic

namespace DkLaw.D.B19870074705
open DkLaw

def law : Law :=
  ⟨"B19870074705", "/eli/lta/1987/747", "BEKH",
   "Bekendtgørelse om inddragelse af Vidåen mellem Højer Sluse og Vidåslusen samt en 250 m strækning vest herfor under de for ferske vande gældende retsregler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870074705
