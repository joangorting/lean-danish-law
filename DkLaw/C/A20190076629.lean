import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20170027530
import DkLaw.D.A20190077229
import DkLaw.D.A20190077729
import DkLaw.D.A20210112229
import DkLaw.D.A20210134729
import DkLaw.D.A20230107429
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260064129
import DkLaw.D.A20260066229
import DkLaw.D.A20260066329
import DkLaw.D.A20260066929
import DkLaw.D.A20260068029
import DkLaw.D.A20260095329

namespace DkLaw.C.A20190076629
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 13", "A20140043329", "9", 1⟩, ⟨"§ 13", "A20140043329", "9", 2⟩, ⟨"§ 13", "A20140043329", "9", 4⟩, ⟨"§ 13", "A20140043329", "9", 5⟩, ⟨"§ 13", "A20140043329", "9 a", 0⟩, ⟨"§ 13", "A20140043329", "10", 1⟩, ⟨"§ 13", "A20140043329", "12", 0⟩, ⟨"§ 13", "A20140043329", "15 c", 0⟩, ⟨"§ 13", "A20140043329", "16", 2⟩, ⟨"§ 13", "A20140043329", "16", 3⟩, ⟨"§ 13", "A20140043329", "16", 6⟩, ⟨"§ 17, stk. 1", "A20140043329", "3", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20170027530_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20170027530", "3", 2⟩, ⟨"§ 34, stk. 3", "A20170027530", "3", 2⟩, ⟨"§ 41, stk. 5", "A20170027530", "3", 2⟩]
def expectedExtFaults_A20170027530_0 : List ParaFault := []
theorem ext_verified_A20170027530_0 : checkExtParaRefsTo DkLaw.D.A20170027530.law extRefs_A20170027530_0 = expectedExtFaults_A20170027530_0 := by decide +kernel

def extRefs_A20190077229_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20190077229", "1 a", 1⟩, ⟨"§ 5, stk. 2", "A20190077229", "3 a", 1⟩, ⟨"§ 5, stk. 2", "A20190077229", "3 b", 1⟩, ⟨"§ 5, stk. 2", "A20190077229", "14", 0⟩]
def expectedExtFaults_A20190077229_0 : List ParaFault := []
theorem ext_verified_A20190077229_0 : checkExtParaRefsTo DkLaw.D.A20190077229.law extRefs_A20190077229_0 = expectedExtFaults_A20190077229_0 := by decide +kernel

def extRefs_A20190077729_0 : List ExtParaRef := [⟨"§ 2", "A20190077729", "1", 0⟩]
def expectedExtFaults_A20190077729_0 : List ParaFault := []
theorem ext_verified_A20190077729_0 : checkExtParaRefsTo DkLaw.D.A20190077729.law extRefs_A20190077729_0 = expectedExtFaults_A20190077729_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20210112229", "4", 2⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 2", "A20210134729", "37", 0⟩, ⟨"§ 2", "A20210134729", "54", 3⟩, ⟨"§ 2", "A20210134729", "68", 0⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20230107429_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20230107429", "6", 2⟩, ⟨"§ 16, stk. 1", "A20230107429", "22", 0⟩]
def expectedExtFaults_A20230107429_0 : List ParaFault := []
theorem ext_verified_A20230107429_0 : checkExtParaRefsTo DkLaw.D.A20230107429.law extRefs_A20230107429_0 = expectedExtFaults_A20230107429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 18, stk. 4", "A20250129429", "152", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20250129829", "450 b", 0⟩, ⟨"§ 16, stk. 2", "A20250129829", "456 r", 2⟩, ⟨"§ 16, stk. 2", "A20250129829", "455", 2⟩, ⟨"§ 33, stk. 2", "A20250129829", "325", 0⟩, ⟨"§ 41, stk. 1", "A20250129829", "448 d", 1⟩, ⟨"§ 42, stk. 1", "A20250129829", "448 b", 0⟩, ⟨"§ 42, stk. 2", "A20250129829", "448 a", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 9", "A20260064129", "50", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 9", "A20260064129 § 50", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20260066229", "9", 0⟩, ⟨"§ 5, stk. 2", "A20260066229", "10", 0⟩, ⟨"§ 5, stk. 2", "A20260066229", "13", 1⟩, ⟨"§ 5, stk. 2", "A20260066229", "18 a", 0⟩, ⟨"§ 6, stk. 2", "A20260066229", "28", 0⟩, ⟨"§ 6, stk. 2", "A20260066229", "29 a", 0⟩, ⟨"§ 6, stk. 2", "A20260066229", "41", 2⟩, ⟨"§ 14, stk. 1", "A20260066229", "31 a", 1⟩, ⟨"§ 14, stk. 1", "A20260066229", "6", 0⟩, ⟨"§ 14, stk. 1", "A20260066229", "7", 0⟩, ⟨"§ 15, stk. 2", "A20260066229", "32", 0⟩, ⟨"§ 15, stk. 4", "A20260066229", "35", 0⟩, ⟨"§ 16, stk. 1", "A20260066229", "5", 0⟩, ⟨"§ 16, stk. 1", "A20260066229", "34", 0⟩, ⟨"§ 16, stk. 1", "A20260066229", "33", 0⟩, ⟨"§ 17, stk. 2", "A20260066229", "6", 0⟩, ⟨"§ 17, stk. 2", "A20260066229", "7", 0⟩, ⟨"§ 21, stk. 1", "A20260066229", "32", 1⟩, ⟨"§ 21, stk. 1", "A20260066229", "32 a", 0⟩, ⟨"§ 21, stk. 2", "A20260066229", "32", 2⟩, ⟨"§ 27, stk. 1", "A20260066229", "11", 0⟩, ⟨"§ 27, stk. 1", "A20260066229", "14", 0⟩, ⟨"§ 27, stk. 1", "A20260066229", "15", 0⟩, ⟨"§ 27, stk. 1", "A20260066229", "15 a", 0⟩, ⟨"§ 27, stk. 1", "A20260066229", "17", 0⟩, ⟨"§ 27, stk. 1", "A20260066229", "21", 0⟩, ⟨"§ 27, stk. 1", "A20260066229", "19", 0⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20260066329", "42", 0⟩, ⟨"§ 6, stk. 2", "A20260066329", "58 b", 1⟩, ⟨"§ 6, stk. 2", "A20260066329", "7", 0⟩, ⟨"§ 6, stk. 2", "A20260066329", "21", 2⟩, ⟨"§ 6, stk. 2", "A20260066329", "13", 3⟩, ⟨"§ 22, stk. 1", "A20260066329", "29", 0⟩, ⟨"§ 22, stk. 1", "A20260066329", "42 a", 0⟩, ⟨"§ 27, stk. 2", "A20260066329", "23", 0⟩, ⟨"§ 40, stk. 4", "A20260066329", "13", 3⟩, ⟨"§ 40, stk. 4", "A20260066329", "4", 0⟩, ⟨"§ 40, stk. 4", "A20260066329", "7", 0⟩, ⟨"§ 40, stk. 4", "A20260066329", "10", 2⟩, ⟨"§ 40, stk. 4", "A20260066329", "11 a", 2⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := [⟨"§ 22, stk. 1", "A20260066329 § 42 a", "repealed_para"⟩]
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20260066929", "6", 2⟩, ⟨"§ 16, stk. 1", "A20260066929", "18", 3⟩, ⟨"§ 16, stk. 1", "A20260066929", "6", 3⟩, ⟨"§ 16, stk. 1", "A20260066929", "18", 4⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 2", "A20260068029", "19", 0⟩, ⟨"§ 24, stk. 1", "A20260068029", "9 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2", "A20260095329", "56 a", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20190076629
