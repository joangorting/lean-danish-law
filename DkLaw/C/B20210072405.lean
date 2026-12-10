import DkLaw.Basic
import DkLaw.D.A20200090830
import DkLaw.D.A20200128129
import DkLaw.D.A20240124329
import DkLaw.D.A20250105929
import DkLaw.D.A20250150029
import DkLaw.D.A20260020729

namespace DkLaw.C.B20210072405
open DkLaw

def extRefs_A20200090830_0 : List ExtParaRef := [⟨"§ 8", "A20200090830", "2", 2⟩]
def expectedExtFaults_A20200090830_0 : List ParaFault := [⟨"§ 8", "A20200090830 § 2, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20200090830_0 : checkExtParaRefsTo DkLaw.D.A20200090830.law extRefs_A20200090830_0 = expectedExtFaults_A20200090830_0 := by decide +kernel

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 8", "A20200128129", "1", 0⟩, ⟨"§ 8", "A20200128129", "1 a", 0⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 20", "A20240124329", "51", 0⟩, ⟨"§ 25, stk. 2", "A20240124329", "15 a", 4⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 72, stk. 1", "A20250105929", "58", 0⟩, ⟨"§ 73", "A20250105929", "60", 0⟩, ⟨"§ 73", "A20250105929", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "23", 4⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 3⟩, ⟨"Indledning (hjemmel)", "A20250105929", "52", 3⟩, ⟨"Indledning (hjemmel)", "A20250105929", "55", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "59", 2⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250105929 § 23, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 8", "A20250150029", "8 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 8", "A20260020729", "1", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20210072405
