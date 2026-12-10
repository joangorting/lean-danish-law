import DkLaw.Basic
import DkLaw.D.A20190069229
import DkLaw.D.A20210173629
import DkLaw.D.A20240092729
import DkLaw.D.A20250129829
import DkLaw.D.A20260011829

namespace DkLaw.C.B20100129705
open DkLaw

def extRefs_A20190069229_0 : List ExtParaRef := [⟨"§ 1", "A20190069229", "1", 5⟩, ⟨"§ 1", "A20190069229", "10 a", 3⟩]
def expectedExtFaults_A20190069229_0 : List ParaFault := []
theorem ext_verified_A20190069229_0 : checkExtParaRefsTo DkLaw.D.A20190069229.law extRefs_A20190069229_0 = expectedExtFaults_A20190069229_0 := by decide +kernel

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"§ 1", "A20210173629", "4", 1⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := []
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1", "A20240092729", "30", 0⟩, ⟨"§ 1", "A20240092729", "71", 2⟩, ⟨"§ 1", "A20240092729", "71", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "101", 1⟩, ⟨"Indledning (hjemmel)", "A20250129829", "832", 5⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1", "A20260011829", "133 a", 6⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20100129705
