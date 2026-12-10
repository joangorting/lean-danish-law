import DkLaw.Basic

namespace DkLaw.D.B20240162605
open DkLaw

def law : Law :=
  ⟨"B20240162605", "/eli/lta/2024/1626", "BEKH",
   "Bekendtgørelse om modultestning på danskuddannelse til voksne udlændinge m.fl.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 7, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 6", "12", 1⟩, ⟨"§ 7, stk. 1", "5", 3⟩, ⟨"§ 10, stk. 1", "13", 3⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "12", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 13, stk. 5", "12", 2⟩, ⟨"§ 13, stk. 6", "13", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240162605
