import DkLaw.Basic

namespace DkLaw.D.B20030063105
open DkLaw

def law : Law :=
  ⟨"B20030063105", "/eli/lta/2003/631", "BEKH",
   "Bekendtgørelse om tilskud m.m. til efteruddannelse og forsøgs- og udviklingsarbejde ved folkehøjskoler, efterskoler, husholdningsskoler og håndarbejdsskoler (frie kostskoler)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 12, stk. 1", "4", 2⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 16, stk. 2", "7", 0⟩, ⟨"§ 16, stk. 2", "11", 0⟩, ⟨"§ 17, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030063105
