import DkLaw.Basic

namespace DkLaw.D.B20190110205
open DkLaw

def law : Law :=
  ⟨"B20190110205", "/eli/lta/2019/1102", "BEKH",
   "Bekendtgørelse om regnskab for efterskoler, frie fagskoler, friskoler og private grundskoler, private institutioner for gymnasiale uddannelser og kombinerede skoler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 1⟩, ⟨"§ 3, stk. 3", "5", 1⟩, ⟨"§ 3, stk. 3", "5", 2⟩, ⟨"§ 3, stk. 3", "5", 3⟩, ⟨"§ 5, stk. 7", "5", 6⟩, ⟨"§ 5, stk. 7", "5", 4⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "3", 2⟩, ⟨"§ 8, stk. 1", "3", 3⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 3⟩, ⟨"§ 8, stk. 1", "5", 4⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190110205
