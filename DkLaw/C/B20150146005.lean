import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20230069129
import DkLaw.D.A20240092329
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20240123029
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429

namespace DkLaw.C.B20150146005
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190121729", "60 g", 4⟩, ⟨"Indledning (hjemmel)", "A20190121729", "78", 1⟩, ⟨"Indledning (hjemmel)", "A20190121729", "78", 2⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20230069129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230069129", "37 f", 2⟩, ⟨"Indledning (hjemmel)", "A20230069129", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20230069129", "48", 2⟩]
def expectedExtFaults_A20230069129_0 : List ParaFault := []
theorem ext_verified_A20230069129_0 : checkExtParaRefsTo DkLaw.D.A20230069129.law extRefs_A20230069129_0 = expectedExtFaults_A20230069129_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240092729", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "77 e", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240114929", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "68 e", 4⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240114929 § 68 e, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240123029", "33 g", 4⟩, ⟨"Indledning (hjemmel)", "A20240123029", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20240123029", "38", 2⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240123029 § 33 g, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "73 f", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260084229 § 73 f, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260096429", "38 f", 4⟩, ⟨"Indledning (hjemmel)", "A20260096429", "59", 1⟩, ⟨"Indledning (hjemmel)", "A20260096429", "59", 2⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260096429 § 38 f, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.B20150146005
