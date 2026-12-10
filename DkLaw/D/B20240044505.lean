import DkLaw.Basic

namespace DkLaw.D.B20240044505
open DkLaw

def law : Law :=
  ⟨"B20240044505", "/eli/lta/2024/445", "BEKH",
   "Bekendtgørelse om den erhvervsøkonomiske diplomuddannelse (HD-uddannelsen)", "HD-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 8, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "6", 3⟩, ⟨"§ 3, stk. 5", "7", 0⟩, ⟨"§ 3, stk. 5", "8", 0⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 2", "5", 0⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 2", "7", 2⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "8", 2⟩, ⟨"§ 11, stk. 2", "4", 1⟩, ⟨"§ 11, stk. 2", "4", 2⟩, ⟨"§ 11, stk. 2", "3", 7⟩, ⟨"§ 11, stk. 2", "7", 1⟩, ⟨"§ 11, stk. 2", "15", 0⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 16, stk. 1", "11", 3⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240044505
