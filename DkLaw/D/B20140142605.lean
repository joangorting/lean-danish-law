import DkLaw.Basic

namespace DkLaw.D.B20140142605
open DkLaw

def law : Law :=
  ⟨"B20140142605", "/eli/lta/2014/1426", "BEKH",
   "Bekendtgørelse om landinspektørerklæringer i henhold til lov om landbrugsejendomme", "Landinspektørbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "6", 1⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 4", "29", 0⟩, ⟨"§ 3, stk. 4", "2", 4⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "3", 4⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 4", "§ 29", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140142605
