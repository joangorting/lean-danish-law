import DkLaw.Basic

namespace DkLaw.D.B20130057005
open DkLaw

def law : Law :=
  ⟨"B20130057005", "/eli/lta/2013/570", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anvendelse af lov om Bruxelles I-forordningen m.v. på konventionen af 30. oktober 2007 om retternes kompetence og om anerkendelse og fuldbyrdelse af re", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130057005
