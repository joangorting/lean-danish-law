import DkLaw.Basic

namespace DkLaw.D.B20130052305
open DkLaw

def law : Law :=
  ⟨"B20130052305", "/eli/lta/2013/523", "BEKH",
   "Bekendtgørelse om anerkendelse og fuldbyrdelse efter Konvention af 30. oktober 2007 om retternes kompetence og om anerkendelse og fuldbyrdelse af retsafgørelser på det civil- og handelsretlige område ", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130052305
