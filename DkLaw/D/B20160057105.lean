import DkLaw.Basic

namespace DkLaw.D.B20160057105
open DkLaw

def law : Law :=
  ⟨"B20160057105", "/eli/lta/2016/571", "BEKH",
   "Bekendtgørelse om opgørelse og indberetning af kapitalgrundlag m.v. for investeringsforvaltningsselskaber, forvaltere af alternative investeringsfonde m.fl.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 9, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 4", "1", 0⟩, ⟨"§ 6, stk. 5", "1", 0⟩, ⟨"§ 6, stk. 6", "1", 0⟩, ⟨"§ 6, stk. 8", "1", 0⟩, ⟨"§ 6, stk. 9", "1", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 7, stk. 1", "6", 4⟩, ⟨"§ 7, stk. 1", "6", 5⟩, ⟨"§ 7, stk. 1", "6", 6⟩, ⟨"§ 8, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160057105
