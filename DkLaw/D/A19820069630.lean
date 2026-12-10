import DkLaw.Basic

namespace DkLaw.D.A19820069630
open DkLaw

def law : Law :=
  ⟨"A19820069630", "/eli/lta/1982/696", "LOVH",
   "Lov om en midlertidig formueafgift af visse pensionskapitaler m.v. (pensionsformueafgiftsloven)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 11, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 1", "3", 4⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 5", "3", 4⟩, ⟨"§ 4, stk. 5", "3", 2⟩, ⟨"§ 4, stk. 6", "3", 4⟩, ⟨"§ 5", "2", 2⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 1", "2", 2⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 2", "12", 2⟩, ⟨"§ 9, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "8", 2⟩, ⟨"§ 10, stk. 1", "7", 1⟩, ⟨"§ 10, stk. 2", "7", 1⟩, ⟨"§ 11, stk. 2", "3", 4⟩, ⟨"§ 11, stk. 3", "6", 0⟩, ⟨"§ 11, stk. 7", "11", 2⟩, ⟨"§ 11, stk. 7", "11", 3⟩, ⟨"§ 11, stk. 7", "11", 5⟩, ⟨"§ 11, stk. 11", "11", 5⟩, ⟨"§ 11, stk. 11", "11", 6⟩, ⟨"§ 11, stk. 11", "11", 7⟩, ⟨"§ 11, stk. 11", "11", 8⟩, ⟨"§ 11, stk. 11", "11", 9⟩, ⟨"§ 11, stk. 11", "11", 10⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "8", 2⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "2", 1⟩, ⟨"§ 13, stk. 1", "2", 2⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 13, stk. 1", "9", 2⟩, ⟨"§ 13, stk. 1", "9", 4⟩, ⟨"§ 13, stk. 1", "9", 5⟩, ⟨"§ 13, stk. 2", "2", 1⟩, ⟨"§ 13, stk. 3", "7", 0⟩, ⟨"§ 13, stk. 3", "8", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 4", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19820069630
