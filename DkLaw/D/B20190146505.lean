import DkLaw.Basic

namespace DkLaw.D.B20190146505
open DkLaw

def law : Law :=
  ⟨"B20190146505", "/eli/lta/2019/1465", "BEKH",
   "Bekendtgørelse om, hvorledes hidtidige arbejdsindtægter opgøres og reguleres m.v. efter § 73 g i lov om aktiv socialpolitik", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "73 g", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 73 g", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190146505
