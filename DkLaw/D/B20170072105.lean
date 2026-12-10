import DkLaw.Basic

namespace DkLaw.D.B20170072105
open DkLaw

def law : Law :=
  ⟨"B20170072105", "/eli/lta/2017/721", "BEKH",
   "Bekendtgørelse om lovvalg mv. ved krisehåndtering af pengeinstitutter, realkreditinstitutter og fondsmæglerselskaber I", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 1, stk. 2", "9", 0⟩, ⟨"§ 1, stk. 2", "12", 0⟩, ⟨"§ 1, stk. 2", "24", 0⟩, ⟨"§ 3", "12", 0⟩, ⟨"§ 3", "22", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 19", "13", 0⟩, ⟨"§ 19", "16", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170072105
