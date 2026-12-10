import DkLaw.Basic

namespace DkLaw.D.B20150129405
open DkLaw

def law : Law :=
  ⟨"B20150129405", "/eli/lta/2015/1294", "BEKH",
   "Bekendtgørelse om anerkendelse og autorisation af organisationer, som udfører inspektion og syn af skibe", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150129405
