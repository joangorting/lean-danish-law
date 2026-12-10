import DkLaw.Basic

namespace DkLaw.D.B20180064205
open DkLaw

def law : Law :=
  ⟨"B20180064205", "/eli/lta/2018/642", "BEKH",
   "Bekendtgørelse om fastsættelse af kapitalkrav, opgørelse af kapitalgrundlag, regnskabsindberetninger og revisionens gennemførelse i betalingsinstitutter og e-pengeinstitutter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 8, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7", "3", 0⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "158", 0⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 7", "11", 1⟩, ⟨"§ 11, stk. 8", "11", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 3⟩, ⟨"§ 15, stk. 1", "14", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 4", "§ 158", "missing_para"⟩, ⟨"§ 15, stk. 1", "§ 14, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180064205
