import DkLaw.Basic

namespace DkLaw.D.B19950075005
open DkLaw

def law : Law :=
  ⟨"B19950075005", "/eli/lta/1995/750", "BEKH",
   "Bekendtgørelse om uddannelse af voksenundervisere", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 5", "4", 3⟩, ⟨"§ 7, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 3", "5", 4⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "7", 3⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 2", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950075005
