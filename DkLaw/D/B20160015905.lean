import DkLaw.Basic

namespace DkLaw.D.B20160015905
open DkLaw

def law : Law :=
  ⟨"B20160015905", "/eli/lta/2016/159", "BEKH",
   "Bekendtgørelse om spildevandsforsyningsselskabers medfinansiering af kommunale og private projekter vedrørende tag- og overfladevand", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "9", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 10, stk. 3", "13", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "6", 2⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 2", "6", 0⟩, ⟨"§ 13, stk. 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160015905
