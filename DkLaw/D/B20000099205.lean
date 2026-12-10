import DkLaw.Basic

namespace DkLaw.D.B20000099205
open DkLaw

def law : Law :=
  ⟨"B20000099205", "/eli/lta/2000/992", "BEKH",
   "Bekendtgørelse om henlæggelse af opgaver og beføjelser efter lov om beskyttelse af havmiljøet til Forsvarskommandoen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "58", 0⟩, ⟨"§ 1", "11", 1⟩, ⟨"§ 1", "11", 2⟩, ⟨"§ 1", "63 a", 0⟩, ⟨"§ 1", "63 b", 1⟩, ⟨"§ 1", "63 b", 2⟩, ⟨"§ 1", "63 b", 3⟩, ⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 58", "missing_para"⟩, ⟨"§ 1", "§ 11", "missing_para"⟩, ⟨"§ 1", "§ 11", "missing_para"⟩, ⟨"§ 1", "§ 63 a", "missing_para"⟩, ⟨"§ 1", "§ 63 b", "missing_para"⟩, ⟨"§ 1", "§ 63 b", "missing_para"⟩, ⟨"§ 1", "§ 63 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20000099205
