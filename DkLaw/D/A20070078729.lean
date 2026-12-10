import DkLaw.Basic

namespace DkLaw.D.A20070078729
open DkLaw

def law : Law :=
  ⟨"A20070078729", "/eli/lta/2007/787", "LBKH",
   "Bekendtgørelse af lov om støtte til de små øsamfund (Østøtteloven)", "Østøtteloven",
   (.node (.node (.node (.node .leaf "1" ⟨"repealed", 0, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ .leaf) "3" ⟨"repealed", 0, []⟩ (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 6, []⟩ .leaf)) "4 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4 a", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 33", "2", 0⟩, ⟨"§ 33", "4", 0⟩, ⟨"§ 33", "5", 0⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "70", 0⟩, ⟨"§ 6, stk. 3", "4 a", 0⟩, ⟨"§ 6, stk. 3", "85", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 2", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 1", "repealed_para"⟩, ⟨"§ 33", "§ 2", "repealed_para"⟩, ⟨"§ 2", "§ 3", "repealed_para"⟩, ⟨"§ 6, stk. 1", "§ 70", "missing_para"⟩, ⟨"§ 6, stk. 3", "§ 85", "missing_para"⟩, ⟨"§ 6, stk. 2", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20070078729
