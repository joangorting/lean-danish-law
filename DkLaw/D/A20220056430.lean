import DkLaw.Basic

namespace DkLaw.D.A20220056430
open DkLaw

def law : Law :=
  ⟨"A20220056430", "/eli/lta/2022/564", "LOVH",
   "Lov om Ledningsejerregistret", "LER-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 8, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 7, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 7, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 4", "5", 2⟩, ⟨"§ 3, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 2", "5", 3⟩, ⟨"§ 6, stk. 2", "5", 4⟩, ⟨"§ 6, stk. 2", "5", 6⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 7", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 3", "16", 1⟩, ⟨"§ 8, stk. 4", "11", 1⟩, ⟨"§ 10, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 12, stk. 5", "10", 0⟩, ⟨"§ 12, stk. 6", "12", 1⟩, ⟨"§ 13, stk. 1", "6", 1⟩, ⟨"§ 13, stk. 1", "6", 3⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "10", 4⟩, ⟨"§ 13, stk. 1", "10", 5⟩, ⟨"§ 13, stk. 3", "10", 4⟩, ⟨"§ 13, stk. 3", "10", 5⟩, ⟨"§ 13, stk. 3", "10", 3⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "13", 2⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 2", "11", 2⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 24, stk. 2", "16", 0⟩, ⟨"§ 27, stk. 1", "5", 1⟩, ⟨"§ 27, stk. 1", "5", 3⟩, ⟨"§ 27, stk. 1", "5", 4⟩, ⟨"§ 27, stk. 1", "8", 1⟩, ⟨"§ 27, stk. 1", "10", 0⟩, ⟨"§ 28, stk. 5", "10", 0⟩, ⟨"§ 28, stk. 6", "10", 1⟩, ⟨"§ 28, stk. 6", "10", 2⟩, ⟨"§ 28, stk. 7", "28", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220056430
