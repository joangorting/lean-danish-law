import DkLaw.Basic

namespace DkLaw.D.B20160092205
open DkLaw

def law : Law :=
  ⟨"B20160092205", "/eli/lta/2016/922", "BEKH",
   "Bekendtgørelse om godtgørelse for skader som følge af offentlighedens adgang til naturen", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "27", 1⟩, ⟨"§ 3", "27", 3⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 12, stk. 2", "18", 0⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 27", "missing_para"⟩, ⟨"§ 3", "§ 27", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 18", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160092205
