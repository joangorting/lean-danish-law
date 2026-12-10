import DkLaw.Basic

namespace DkLaw.D.A20070078829
open DkLaw

def law : Law :=
  ⟨"A20070078829", "/eli/lta/2007/788", "LBKH",
   "Bekendtgørelse af Lov om Domaineeiendommes Afhændelse", "",
   (.node (.node (.node .leaf "1" ⟨"repealed", 0, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ (.node .leaf "3" ⟨"repealed", 0, []⟩ .leaf)) "4" ⟨"repealed", 0, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "1", 0⟩, ⟨"§ 6, stk. 3", "2", 0⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 3", "6", 0⟩, ⟨"§ 6, stk. 3", "23", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 3", "§ 1", "repealed_para"⟩, ⟨"§ 6, stk. 3", "§ 2", "repealed_para"⟩, ⟨"§ 6, stk. 3", "§ 3", "repealed_para"⟩, ⟨"§ 6, stk. 3", "§ 4", "repealed_para"⟩, ⟨"§ 6, stk. 3", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20070078829
