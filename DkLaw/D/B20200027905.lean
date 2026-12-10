import DkLaw.Basic

namespace DkLaw.D.B20200027905
open DkLaw

def law : Law :=
  ⟨"B20200027905", "/eli/lta/2020/279", "BEKH",
   "Bekendtgørelse for Grønland om henlæggelse af visse beføjelser til Søfartsstyrelsen og om klageadgang m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 2", "482", 0⟩, ⟨"§ 3", "14", 2⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 2", "154", 1⟩, ⟨"§ 9, stk. 2", "187", 0⟩, ⟨"§ 9, stk. 2", "199", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 3", "10", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 482", "missing_para"⟩, ⟨"§ 3", "§ 14", "missing_para"⟩, ⟨"§ 9, stk. 2", "§ 154", "missing_para"⟩, ⟨"§ 9, stk. 2", "§ 187", "missing_para"⟩, ⟨"§ 9, stk. 2", "§ 199", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200027905
