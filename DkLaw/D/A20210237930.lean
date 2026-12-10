import DkLaw.Basic

namespace DkLaw.D.A20210237930
open DkLaw

def law : Law :=
  ⟨"A20210237930", "/eli/lta/2021/2379", "LOVH",
   "Lov om projektering og anlæg af en energiø i Nordsøen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 1⟩, ⟨"§ 1, stk. 2", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "10", 1⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17", "3", 0⟩, ⟨"§ 17", "4", 0⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210237930
