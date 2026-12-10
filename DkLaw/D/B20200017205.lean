import DkLaw.Basic

namespace DkLaw.D.B20200017205
open DkLaw

def law : Law :=
  ⟨"B20200017205", "/eli/lta/2020/172", "BEKH",
   "Bekendtgørelse om forvaltningslovens anvendelse på virksomhed der udøves af Sundhed.dk og MedCom", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200017205
