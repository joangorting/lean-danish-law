import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20240165330
import DkLaw.D.A20260044229
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250058205
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 4", "A20240165130", "47", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20240165330_0 : List ExtParaRef := [⟨"§ 2", "A20240165330", "8", 1⟩, ⟨"§ 4", "A20240165330", "8", 1⟩, ⟨"§ 5", "A20240165330", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20240165330", "8", 3⟩]
def expectedExtFaults_A20240165330_0 : List ParaFault := []
theorem ext_verified_A20240165330_0 : checkExtParaRefsTo DkLaw.D.A20240165330.law extRefs_A20240165330_0 = expectedExtFaults_A20240165330_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 3", "A20260044229", "72", 1⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 3", "A20260089629", "213", 1⟩, ⟨"§ 3", "A20260089629", "213", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250058205
