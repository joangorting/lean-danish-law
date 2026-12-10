import DkLaw.Basic

namespace DkLaw.D.B20150090005
open DkLaw

def law : Law :=
  ⟨"B20150090005", "/eli/lta/2015/900", "BEKH",
   "Bekendtgørelse for Færøerne om opgørelse af risikoeksponeringer, kapitalgrundlag og solvensbehov", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 8, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 9, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 9, stk. 1", "9", 3⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "11", 2⟩, ⟨"§ 11, stk. 4", "4", 2⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 2", "167", 1⟩, ⟨"§ 12, stk. 2", "167", 2⟩, ⟨"§ 12, stk. 2", "168", 0⟩, ⟨"§ 12, stk. 2", "167", 3⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "158", 0⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 5", "169", 2⟩, ⟨"§ 12, stk. 5", "169", 3⟩, ⟨"§ 12, stk. 5", "169", 4⟩, ⟨"§ 12, stk. 5", "169", 5⟩, ⟨"§ 12, stk. 5", "170", 0⟩, ⟨"§ 12, stk. 5", "171", 0⟩, ⟨"§ 12, stk. 5", "12", 1⟩, ⟨"§ 12, stk. 6", "172", 0⟩, ⟨"§ 12, stk. 6", "177", 0⟩, ⟨"§ 12, stk. 6", "12", 1⟩, ⟨"§ 12, stk. 7", "12", 1⟩, ⟨"§ 12, stk. 8", "12", 1⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 14, stk. 9", "1", 1⟩, ⟨"§ 15, stk. 1", "3", 1⟩, ⟨"§ 15, stk. 1", "4", 1⟩, ⟨"§ 15, stk. 1", "6", 1⟩, ⟨"§ 15, stk. 1", "6", 2⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "9", 1⟩, ⟨"§ 15, stk. 1", "9", 2⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 1", "§ 9, stk. 3", "stk_out_of_range"⟩, ⟨"§ 12, stk. 2", "§ 167", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 167", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 168", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 167", "missing_para"⟩, ⟨"§ 12, stk. 4", "§ 158", "missing_para"⟩, ⟨"§ 12, stk. 5", "§ 169", "missing_para"⟩, ⟨"§ 12, stk. 5", "§ 169", "missing_para"⟩, ⟨"§ 12, stk. 5", "§ 169", "missing_para"⟩, ⟨"§ 12, stk. 5", "§ 169", "missing_para"⟩, ⟨"§ 12, stk. 5", "§ 170", "missing_para"⟩, ⟨"§ 12, stk. 5", "§ 171", "missing_para"⟩, ⟨"§ 12, stk. 6", "§ 172", "missing_para"⟩, ⟨"§ 12, stk. 6", "§ 177", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150090005
