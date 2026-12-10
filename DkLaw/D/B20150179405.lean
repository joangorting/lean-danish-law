import DkLaw.Basic

namespace DkLaw.D.B20150179405
open DkLaw

def law : Law :=
  ⟨"B20150179405", "/eli/lta/2015/1794", "BEKH",
   "Bekendtgørelse om særlige pligter for fremstillere, leverandører og importører m.v. af stoffer og materialer efter lov om arbejdsmiljø", "Leverandørbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "12", 0⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 9", "5", 1⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 9", "13", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 11, stk. 2", "5", 1⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 18, stk. 1", "5", 1⟩, ⟨"§ 18, stk. 1", "5", 2⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "13", 1⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150179405
