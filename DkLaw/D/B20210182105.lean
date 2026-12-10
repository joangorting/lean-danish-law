import DkLaw.Basic

namespace DkLaw.D.B20210182105
open DkLaw

def law : Law :=
  ⟨"B20210182105", "/eli/lta/2021/1821", "BEKH",
   "Bekendtgørelse om skibes bygning og udstyr m.v., passagerskibe i national fart", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "8", 2⟩, ⟨"§ 11, stk. 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210182105
