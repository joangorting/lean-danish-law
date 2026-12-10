import DkLaw.Basic

namespace DkLaw.D.A19750018230
open DkLaw

def law : Law :=
  ⟨"A19750018230", "/eli/lta/1975/182", "LOVH",
   "Lov om nordisk vidnepligt.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 4", "5", 1⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 10", "10", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10", "§ 11", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19750018230
