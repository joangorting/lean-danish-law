import DkLaw.Basic
import DkLaw.D.A20230105029
import DkLaw.D.A20240092729
import DkLaw.D.B20240134605

namespace DkLaw.C.B20260113305
open DkLaw

def extRefs_A20230105029_0 : List ExtParaRef := [⟨"§ 77", "A20230105029", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230105029", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20230105029", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20230105029", "24", 2⟩, ⟨"Indledning (hjemmel)", "A20230105029", "25", 1⟩]
def expectedExtFaults_A20230105029_0 : List ParaFault := []
theorem ext_verified_A20230105029_0 : checkExtParaRefsTo DkLaw.D.A20230105029.law extRefs_A20230105029_0 = expectedExtFaults_A20230105029_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 2", "A20240092729", "8", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_B20240134605_0 : List ExtParaRef := [⟨"§ 42, stk. 1", "B20240134605", "31", 0⟩, ⟨"§ 42, stk. 1", "B20240134605", "38", 0⟩]
def expectedExtFaults_B20240134605_0 : List ParaFault := []
theorem ext_verified_B20240134605_0 : checkExtParaRefsTo DkLaw.D.B20240134605.law extRefs_B20240134605_0 = expectedExtFaults_B20240134605_0 := by decide +kernel

end DkLaw.C.B20260113305
