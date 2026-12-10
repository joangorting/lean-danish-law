import DkLaw.Basic

namespace DkLaw.D.B19880065105
open DkLaw

def law : Law :=
  ⟨"B19880065105", "/eli/lta/1988/651", "BEKH",
   "Bekendtgørelse om politibestemmelser m.v. for jernbaner under privatdrift", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "49", 1⟩, ⟨"§ 2, stk. 1", "44", 0⟩, ⟨"§ 2, stk. 1", "47", 0⟩, ⟨"§ 2, stk. 2", "49", 1⟩, ⟨"§ 2, stk. 2", "51", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 49", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 44", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 47", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 49", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 51", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19880065105
