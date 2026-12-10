import DkLaw.Basic

namespace DkLaw.D.B20210181705
open DkLaw

def law : Law :=
  ⟨"B20210181705", "/eli/lta/2021/1817", "BEKH",
   "Bekendtgørelse om skibes bygning og udstyr m.v., mindre passagerskibe m.v. i national fart", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 1⟩, ⟨"§ 2, stk. 2", "7", 0⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 3⟩, ⟨"§ 4, stk. 1", "2", 4⟩, ⟨"§ 5, stk. 2", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 7", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210181705
