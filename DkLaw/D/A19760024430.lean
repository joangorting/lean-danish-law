import DkLaw.Basic

namespace DkLaw.D.A19760024430
open DkLaw

def law : Law :=
  ⟨"A19760024430", "/eli/lta/1976/244", "LOVH",
   "Lov om sikkerhedsmæssige og miljømæssige forhold ved atomanlæg m.v. (Atomanlægsloven)", "Atomanlægsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "15", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 3", "1", 0⟩, ⟨"§ 3, stk. 5", "1", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 3", "1", 0⟩, ⟨"§ 12, stk. 2", "3", 4⟩, ⟨"§ 12, stk. 2", "4", 1⟩, ⟨"§ 12, stk. 3", "4", 2⟩, ⟨"§ 12, stk. 3", "4", 4⟩, ⟨"§ 12, stk. 3", "5", 2⟩, ⟨"§ 13, stk. 1", "7", 1⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "14", 2⟩, ⟨"§ 14, stk. 4", "3", 1⟩, ⟨"§ 14, stk. 7", "3", 4⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "7", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18, stk. 2", "11", 0⟩, ⟨"§ 18, stk. 2", "12", 1⟩, ⟨"§ 18, stk. 3", "3", 0⟩, ⟨"§ 18, stk. 3", "6", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 2", "18", 3⟩, ⟨"§ 20", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19760024430
