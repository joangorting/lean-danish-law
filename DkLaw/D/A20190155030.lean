import DkLaw.Basic

namespace DkLaw.D.A20190155030
open DkLaw

def law : Law :=
  ⟨"A20190155030", "/eli/lta/2019/1550", "LOVH",
   "Lov om et midlertidigt børnetilskud til visse forsørgere", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 3", "1", 0⟩, ⟨"§ 5, stk. 3", "3", 0⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "25 c", 1⟩, ⟨"§ 7, stk. 2", "25 c", 2⟩, ⟨"§ 10", "25 c", 1⟩, ⟨"§ 10", "25 c", 2⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 2", "5", 0⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 17", "1", 0⟩, ⟨"§ 17", "3", 0⟩, ⟨"§ 17", "4", 1⟩, ⟨"§ 17", "6", 2⟩, ⟨"§ 19, stk. 2", "1", 0⟩, ⟨"§ 19, stk. 2", "18", 0⟩, ⟨"§ 19, stk. 4", "2", 0⟩, ⟨"§ 19, stk. 4", "4", 2⟩, ⟨"§ 19, stk. 4", "4", 5⟩, ⟨"§ 19, stk. 4", "5", 1⟩, ⟨"§ 19, stk. 4", "6", 2⟩, ⟨"§ 19, stk. 4", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 2", "§ 25 c", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 25 c", "missing_para"⟩, ⟨"§ 10", "§ 25 c", "missing_para"⟩, ⟨"§ 10", "§ 25 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190155030
