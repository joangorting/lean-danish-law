import DkLaw.Basic

namespace DkLaw.D.A20230040730
open DkLaw

def law : Law :=
  ⟨"A20230040730", "/eli/lta/2023/407", "LOVH",
   "Lov om administration af den fælles landbrugspolitik m.v.", "CAP-loven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)))) "27" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 5, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "1", 1⟩, ⟨"§ 6", "1", 1⟩, ⟨"§ 6", "1", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 14, stk. 2", "5", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 23", "1", 1⟩, ⟨"§ 24, stk. 3", "1", 1⟩, ⟨"§ 24, stk. 3", "1", 2⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 28, stk. 1", "8", 1⟩, ⟨"§ 28, stk. 1", "8", 2⟩, ⟨"§ 28, stk. 1", "10", 1⟩, ⟨"§ 28, stk. 1", "10", 2⟩, ⟨"§ 28, stk. 1", "14", 0⟩, ⟨"§ 28, stk. 1", "15", 0⟩, ⟨"§ 28, stk. 1", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230040730
