import DkLaw.Basic

namespace DkLaw.D.A19940043030
open DkLaw

def law : Law :=
  ⟨"A19940043030", "/eli/lta/1994/430", "LOVH",
   "Lov om massemediers informationsdatabaser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 7, []⟩ .leaf))) "19" ⟨"active", 8, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "10", 1⟩, ⟨"§ 6, stk. 2", "13", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 1", "12", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 1", "8", 2⟩, ⟨"§ 12, stk. 1", "8", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 1", "8", 3⟩, ⟨"§ 13, stk. 1", "8", 4⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "8", 1⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "11", 1⟩, ⟨"§ 16, stk. 1", "11", 3⟩, ⟨"§ 16, stk. 1", "13", 1⟩, ⟨"§ 16, stk. 1", "13", 2⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 7", "27", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 18, stk. 7", "§ 27", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19940043030
