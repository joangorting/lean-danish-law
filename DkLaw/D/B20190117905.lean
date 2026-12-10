import DkLaw.Basic

namespace DkLaw.D.B20190117905
open DkLaw

def law : Law :=
  ⟨"B20190117905", "/eli/lta/2019/1179", "BEKH",
   "Bekendtgørelse om 6 ugers jobrettet uddannelse til forsikrede ledige", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 6, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 14, stk. 3", "3", 0⟩, ⟨"§ 14, stk. 3", "14", 4⟩, ⟨"§ 14, stk. 4", "14", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190117905
