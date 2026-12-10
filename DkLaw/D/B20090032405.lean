import DkLaw.Basic

namespace DkLaw.D.B20090032405
open DkLaw

def law : Law :=
  ⟨"B20090032405", "/eli/lta/2009/324", "BEKH",
   "Bekendtgørelse om fritagelse for betaling til dækning af offentlige forpligtelser for forbrug af elektricitet til produktion af varme i medfør af § 9 a i lov om elforsyning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "3", 0⟩, ⟨"§ 2, stk. 1", "11", 17⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 4", "6", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "11", 3⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 2", "3", 1⟩, ⟨"§ 7, stk. 4", "4", 2⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 2", "2", 1⟩, ⟨"§ 8, stk. 2", "3", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 11, stk. 3", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 11, stk. 17", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090032405
