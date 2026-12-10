import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229
import DkLaw.D.B20230090705

namespace DkLaw.C.B20150042305
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "106", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "107", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "18", 3⟩, ⟨"§ 3, stk. 1", "A20260098229", "111", 3⟩, ⟨"§ 4", "A20260098229", "106", 0⟩, ⟨"§ 4", "A20260098229", "107", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "109", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20230090705_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20230090705", "7", 0⟩]
def expectedExtFaults_B20230090705_0 : List ParaFault := []
theorem ext_verified_B20230090705_0 : checkExtParaRefsTo DkLaw.D.B20230090705.law extRefs_B20230090705_0 = expectedExtFaults_B20230090705_0 := by decide +kernel

end DkLaw.C.B20150042305
