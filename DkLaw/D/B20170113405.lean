import DkLaw.Basic

namespace DkLaw.D.B20170113405
open DkLaw

def law : Law :=
  ⟨"B20170113405", "/eli/lta/2017/1134", "BEKH",
   "Bekendtgørelse om underretning ved udgang og løsladelse mv. samt ved medvirken i tv- eller radioprogrammer eller portrætinterview", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 3", "1", 0⟩, ⟨"§ 9, stk. 2", "1", 1⟩, ⟨"§ 9, stk. 3", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170113405
