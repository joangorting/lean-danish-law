import DkLaw.Basic
import DkLaw.D.A20230146129
import DkLaw.D.A20240019929
import DkLaw.D.A20240020029
import DkLaw.D.A20240103129
import DkLaw.D.A20240114929
import DkLaw.D.A20240123029
import DkLaw.D.A20250024529
import DkLaw.D.A20250033129
import DkLaw.D.A20260084229
import DkLaw.D.B20170152005

namespace DkLaw.C.B20240160805
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 10", "A20230146129", "10", 0⟩, ⟨"§ 10", "A20230146129", "17", 0⟩, ⟨"§ 10", "A20230146129", "23 d", 2⟩, ⟨"§ 10", "A20230146129", "23 u", 0⟩, ⟨"§ 10", "A20230146129", "28", 0⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

def extRefs_A20240019929_0 : List ExtParaRef := [⟨"§ 10", "A20240019929", "3 a", 1⟩, ⟨"§ 10", "A20240019929", "4", 1⟩]
def expectedExtFaults_A20240019929_0 : List ParaFault := []
theorem ext_verified_A20240019929_0 : checkExtParaRefsTo DkLaw.D.A20240019929.law extRefs_A20240019929_0 = expectedExtFaults_A20240019929_0 := by decide +kernel

def extRefs_A20240020029_0 : List ExtParaRef := [⟨"§ 10", "A20240020029", "3 d", 3⟩]
def expectedExtFaults_A20240020029_0 : List ParaFault := []
theorem ext_verified_A20240020029_0 : checkExtParaRefsTo DkLaw.D.A20240020029.law extRefs_A20240020029_0 = expectedExtFaults_A20240020029_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 10", "A20240103129", "22 a", 0⟩, ⟨"§ 10", "A20240103129", "25", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 10", "A20240114929", "18", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 4, stk. 7", "A20240123029", "7", 0⟩, ⟨"§ 10", "A20240123029", "7", 0⟩, ⟨"§ 10", "A20240123029", "20", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20250024529", "3", 5⟩, ⟨"§ 4, stk. 4", "A20250024529", "3", 0⟩, ⟨"§ 4, stk. 5", "A20250024529", "16 a", 0⟩, ⟨"§ 10", "A20250024529", "3", 0⟩, ⟨"§ 10", "A20250024529", "16 a", 0⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 2", "A20250033129", "5", 0⟩, ⟨"§ 2", "A20250033129", "6", 0⟩, ⟨"§ 2", "A20250033129", "7", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260084229", "40", 0⟩, ⟨"§ 4, stk. 12", "A20260084229", "19", 1⟩, ⟨"§ 4, stk. 12", "A20260084229", "28", 3⟩, ⟨"§ 4, stk. 12", "A20260084229", "33", 0⟩, ⟨"§ 10", "A20260084229", "28", 0⟩, ⟨"§ 10", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20170152005_0 : List ExtParaRef := [⟨"§ 10", "B20170152005", "2", 0⟩, ⟨"§ 10", "B20170152005", "1", 1⟩]
def expectedExtFaults_B20170152005_0 : List ParaFault := []
theorem ext_verified_B20170152005_0 : checkExtParaRefsTo DkLaw.D.B20170152005.law extRefs_B20170152005_0 = expectedExtFaults_B20170152005_0 := by decide +kernel

end DkLaw.C.B20240160805
