import DkLaw.Basic

namespace DkLaw.D.A20180129330
open DkLaw

def law : Law :=
  ⟨"A20180129330", "/eli/lta/2018/1293", "LOVH",
   "Lov om indgåelse af protokol om ændring af dobbeltbeskatningsoverenskomsten mellem Danmark og Nederlandene", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20180129330
