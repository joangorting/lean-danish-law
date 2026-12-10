import DkLaw.Basic

namespace DkLaw.D.B20190083205
open DkLaw

def law : Law :=
  ⟨"B20190083205", "/eli/lta/2019/832", "BEKH",
   "Bekendtgørelse om tilskud til udviklings- og demonstrationsprojekter, som fremmer lagring af vedvarende energi", "Energilagringspuljen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9", "7", 2⟩, ⟨"§ 10, stk. 1", "7", 2⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 2", "7", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190083205
