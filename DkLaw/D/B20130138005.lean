import DkLaw.Basic

namespace DkLaw.D.B20130138005
open DkLaw

def law : Law :=
  ⟨"B20130138005", "/eli/lta/2013/1380", "BEKH",
   "Bekendtgørelse om væsentlige opgaver i relation til delegation efter lov om forvaltere af alternative investeringsfonde m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130138005
